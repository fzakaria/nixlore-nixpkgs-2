From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkedin-matrix: init at 0.5.1
Date: Sat, 09 Apr 2022 07:50:34 +0000
Message-ID: <134816.rc846596567@nixpkgs.nixlore.dev>
In-Reply-To: <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev> <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816#discussion_r846596567
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkedin-messaging/default.nix b/pkgs/development/python-modules/linkedin-messaging/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  pythonImportsCheck = [ "linkedin_messaging" ];
> +
> +  meta = with lib; {
> +    description = "An unofficial API for interacting with LinkedIn Messaging.";
> +    homepage = "https://github.com/sumnerevans/linkedin-messaging-api";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.sumnerevans ];

```suggestion
    maintainers = with maintainers; [ sumnerevans ];
```
