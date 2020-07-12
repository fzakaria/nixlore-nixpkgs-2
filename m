From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 11:58:42 +0000
Message-ID: <92936.rc453307333@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453307333
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-agent/yubikey-agent.service b/pkgs/tools/security/yubikey-agent/yubikey-agent.service
> @@ -0,0 +1,35 @@
> +[Unit]
> +Description=Seamless ssh-agent for YubiKeys
> +Documentation=https://filippo.io/yubikey-agent
> +
> +[Service]
> +ExecStart=/usr/local/bin/yubikey-agent -l %t/yubikey-agent/yubikey-agent.sock

```suggestion
ExecStart=@bin@yubikey-agent -l %t/yubikey-agent/yubikey-agent.sock
```
