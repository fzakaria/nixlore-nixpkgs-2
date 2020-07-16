From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.15.2 -> 1.15.3
Date: Thu, 16 Jul 2020 00:40:06 +0000
Message-ID: <93177.rc455443609@nixpkgs.nixlore.dev>
In-Reply-To: <93177@nixpkgs.nixlore.dev>
References: <93177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93177#discussion_r455443609
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opt-einsum/test-value_error.diff b/pkgs/development/python-modules/opt-einsum/test-value_error.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/opt_einsum/tests/test_input.py
> ++++ b/opt_einsum/tests/test_input.py
> +@@ -34,7 +34,7 @@ def test_type_errors():
> +         contract("", 0, out='test')
> + 
> +     # order parameter must be a valid order
> +-    with pytest.raises(TypeError):
> ++    with pytest.raises(ValueError):

I don't feel like this is a nixpkgs-specific issue, is there a way to upstream it?
