From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeysnail: init at 0.4.0
Date: Fri, 05 Feb 2021 14:06:45 +0000
Message-ID: <110944.rc570990314@nixpkgs.nixlore.dev>
In-Reply-To: <110944.patch.32ec300db413@nixpkgs.nixlore.dev>
References: <110944@nixpkgs.nixlore.dev> <110944.patch.32ec300db413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110944#discussion_r570990314
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xkeysnail/default.nix b/pkgs/tools/X11/xkeysnail/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "mooz";
> +    repo = pname;
> +    rev = "bf3c93b4fe6efd42893db4e6588e5ef1c4909cfb";
> +    sha256 = "0plcpb4ndzfsd5hj32m0g32swnhyph9sd759cdhhzmjvlq3j8q6p";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
