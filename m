From: "AndrewCloete" <AndrewCloete@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Tue, 02 Jul 2024 10:20:21 +0000
Message-ID: <236151.c2202662794@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-2202662794
X-GitHub-Login: AndrewCloete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround if you are in a hurry is to use `npx`. This does defeat the purpose of using `nix` though
```
npx aws-cdk init app --language python
```
