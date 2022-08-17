From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-users: init at 2.1
Date: Wed, 17 Aug 2022 22:09:40 +0000
Message-ID: <184803.rc948476053@nixpkgs.nixlore.dev>
In-Reply-To: <184803@nixpkgs.nixlore.dev>
References: <184803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184803#discussion_r948476053
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/apache-users/optional-args.patch b/pkgs/tools/security/apache-users/optional-args.patch
> @@ -0,0 +1,24 @@
> [...]
> + 
> + 
> +-if (!(exists $opts{h})||!(exists $opts{p})||!(exists $opts{l})||!(exists $opts{e})){ &usage;}
> ++if (!(exists $opts{h})){ &usage;}
> + 
> + sub usage{
> +-print "\nUSAGE: apache.pl [-h 1.2.3.4] [-l names] [-p 80] [-s (SSL Support 1=true 0=false)] [-e 403 (http code)] [-t threads]\n\n ";
> ++print "\nUSAGE: apache.pl -h 1.2.3.4 [-l names] [-p 80] [-s (SSL Support 1=true 0=false)] [-e 403 (http code)] [-t threads]\n\n ";

```suggestion
+print "\nUSAGE: apache-users -h 1.2.3.4 [-l names] [-p 80] [-s (SSL Support 1=true 0=false)] [-e 403 (http code)] [-t threads]\n\n ";
```
