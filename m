From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intensity-normalization: init at 2.0.1
Date: Thu, 02 Sep 2021 05:10:19 +0000
Message-ID: <136414.rc700749315@nixpkgs.nixlore.dev>
In-Reply-To: <136414.patch.e2ffd42cd3b7@nixpkgs.nixlore.dev>
References: <136414@nixpkgs.nixlore.dev> <136414.patch.e2ffd42cd3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136414#discussion_r700749315
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/intensity-normalization/default.nix b/pkgs/applications/science/biology/intensity-normalization/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  checkInputs = [ pytestCheckHook ];
> +  propagatedBuildInputs = [
> +    matplotlib
> +    nibabel
> +    numpy
> +    scikit-fuzzy
> +    scikitimage
> +    scikitlearn

```suggestion
    scikit-learn
```
