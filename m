From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkedin-matrix: init at 0.5.1
Date: Sat, 09 Apr 2022 07:53:32 +0000
Message-ID: <134816.rc846596826@nixpkgs.nixlore.dev>
In-Reply-To: <134816.patch.211a7b0039d2@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev> <134816.patch.211a7b0039d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816#discussion_r846596826
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/linkedin-matrix/default.nix b/pkgs/servers/linkedin-matrix/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pythonImportsCheck = [ "linkedin_matrix" ];
> +
> +  meta = with lib; {
> +    description = "A LinkedIn Messaging <-> Matrix bridge.";
> +    homepage = "https://gitlab.com/beeper/linkedin";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.sumnerevans ];
> +  };

```suggestion
    license = with licenses; [ asl20 ];
    maintainers = with maintainers; [ sumnerevans ];
  };
```
