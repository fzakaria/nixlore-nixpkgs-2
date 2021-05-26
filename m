From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 15:31:28 +0000
Message-ID: <124435.rc639841991@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639841991
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +          Upstream documentation contains the following warning:
> +          You should not join Matrix rooms without asking the admins first.
> +          We do not know whether Conduit is safe for general use yet, so you
> +          should assume there is some chance that it breaks rooms permanently
> +          for all participating users. We are not aware of such a bug today,
> +          but we would like to do more testing.
> +
> +          This option will be removed upon removal of this warning.

```suggestion
          This option will be removed upon removal of this warning from the upstream documentation.
```
