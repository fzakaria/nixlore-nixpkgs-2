From: "maxwnewcomer" <maxwnewcomer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Thu, 23 Jan 2025 16:39:32 +0000
Message-ID: <236151.c2610353351@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-2610353351
X-GitHub-Login: maxwnewcomer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to my shell hook fixed the `aws-cdk` package for me. 
```shell 
export npm_config_user_agent=""
```

I was also running into the

```shell
Cannot read properties of undefined (reading 'replace')
```
