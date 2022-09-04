From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyberchef: init at 9.46.0
Date: Sun, 04 Sep 2022 17:19:23 +0000
Message-ID: <189242.rc962344888@nixpkgs.nixlore.dev>
In-Reply-To: <189242.patch.5e272c377df1@nixpkgs.nixlore.dev>
References: <189242@nixpkgs.nixlore.dev> <189242.patch.5e272c377df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189242#discussion_r962344888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyberchef/default.nix b/pkgs/tools/misc/cyberchef/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with lib; {
> +    description = "The Cyber Swiss Army Knife for encryption, encoding, compression and data analysis.";
> +    homepage = "https://gchq.github.io/CyberChef";
> +    maintainers = with maintainers; [ sebastianblunt ];
> +    license = licenses.asl20;
> +  };
> +
> +}

```suggestion
  };
}
```
