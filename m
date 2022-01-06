From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] nocodb: init at 0.84.1
Date: Thu, 06 Jan 2022 23:55:21 +0000
Message-ID: <153749.c1007023602@nixpkgs.nixlore.dev>
In-Reply-To: <153749@nixpkgs.nixlore.dev>
References: <153749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153749#issuecomment-1007023602
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to compile and run it in ArchLinux:

```
pacman -S ts-node
git clone https://github.com/nocodb/nocodb
cd nocodb
# run backend
cd packages/nocodb
npm install
ts-node src/example/docker --log-error --project tsconfig.json
```

The daemon is listening on :8080 

I would like to test this on NixOS but unfortunately the ts-node program is not yet ready on NixOS
