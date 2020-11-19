From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.4.0 -> 0.5.2
Date: Thu, 19 Nov 2020 17:41:09 +0000
Message-ID: <103472.rc527076692@nixpkgs.nixlore.dev>
In-Reply-To: <103472.rc523771254@nixpkgs.nixlore.dev>
References: <103472@nixpkgs.nixlore.dev> <103472.rc523771254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103472#discussion_r527076692
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/runtime-sharedir.patch b/pkgs/applications/networking/mailreaders/aerc/runtime-sharedir.patch
> @@ -26,31 +26,32 @@ index d1c755d..1185a96 100644
> [...]
>  +++ b/config/config.go
> -@@ -355,6 +355,11 @@ func LoadConfigFromFile(root *string, sharedir string) (*AercConfig, error) {
> +@@ -467,6 +467,11 @@ func LoadConfigFromFile(root *string, sharedir string) (*AercConfig, error) {
>   			return nil, err
>   		}
>   	}
>  +	if sec, err := file.GetSection("templates"); err == nil {
> -+		if key, err := sec.GetKey("template-dirs"); err == nil {

No reason - I think I must have had my editor misconfigured when I was remaking the patch.
