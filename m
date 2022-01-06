From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] nocodb: init at 0.84.1
Date: Thu, 06 Jan 2022 17:53:11 +0000
Message-ID: <153749.c1006793548@nixpkgs.nixlore.dev>
In-Reply-To: <153749@nixpkgs.nixlore.dev>
References: <153749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153749#issuecomment-1006793548
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure yet on how to run the backend and frontend servers. Backend server should be present at:
```
/nix/store/[...]-nocodb-0.84.1/lib/node_modules/nocodb/packages/nocodb
```
According to `package.json` the `run` command will execute:
```
ts-node src/example/docker
```
Where `src/example/docker.ts` is a typescript file. Should we run it with `ts-node`?

Is anyone familiar with this? @SuperSandro2000 @happysalada @aanderse
