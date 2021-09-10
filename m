From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Fri, 10 Sep 2021 17:15:09 +0000
Message-ID: <136897.rc706344893@nixpkgs.nixlore.dev>
In-Reply-To: <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev> <136897.patch.bc4d8649d9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r706344893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix b/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      platforms = platforms.linux;
> +      downloadPage =
> +        "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_eu&os=128";
> +      maintainers = [ ];
> +    };
> +  };
> +
> +}

```suggestion
      downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_eu&os=128";
      maintainers = [ ];
    };
  };
}
```
