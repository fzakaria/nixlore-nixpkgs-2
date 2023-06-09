From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskserver: Enable cfg.group to read clients' certificates
Date: Fri, 09 Jun 2023 05:25:25 +0000
Message-ID: <235847.rc1223857167@nixpkgs.nixlore.dev>
In-Reply-To: <235847.rc1217128174@nixpkgs.nixlore.dev>
References: <235847@nixpkgs.nixlore.dev> <235847.rc1217128174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235847#discussion_r1223857167
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskserver/helper-tool.py b/nixos/modules/services/misc/taskserver/helper-tool.py
> @@ -90,7 +94,7 @@ def certtool_cmd(*args, **kwargs):
>      """
>      return subprocess.check_output(
>          [CERTTOOL_COMMAND] + list(args),
> -        preexec_fn=lambda: os.umask(0o077),

I sadly don't have time to test this, but LGTM :+1:
