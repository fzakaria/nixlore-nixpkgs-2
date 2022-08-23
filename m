From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 20:26:48 +0000
Message-ID: <188035.rc953079397@nixpkgs.nixlore.dev>
In-Reply-To: <188035.r1082791186@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.r1082791186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953079397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/symlink/symlink.go b/pkgs/development/tools/gomod2nix/builder/symlink/symlink.go
> @@ -0,0 +1,110 @@
> [...]
> +// type Output struct {
> +// 	SchemaVersion int                 `json:"schema"`
> +// 	Mod           map[string]*Package `json:"mod"`
> +// }
> +
> +func main() {
> +
> +	// var output Output

```suggestion
func main() {
```


if need to vendor upstream files then I would appreciate if they do not have commented code.
