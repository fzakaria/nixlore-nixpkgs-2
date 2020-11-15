From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.4.0 -> 0.5.2
Date: Sun, 15 Nov 2020 15:08:41 +0000
Message-ID: <103472.rc523771254@nixpkgs.nixlore.dev>
In-Reply-To: <103472.patch.42469047d73f@nixpkgs.nixlore.dev>
References: <103472@nixpkgs.nixlore.dev> <103472.patch.42469047d73f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103472#discussion_r523771254
X-GitHub-Login: wizeman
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

Any reason why you changed these 2 characters from spaces to tabs?
