From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Fri, 13 Oct 2023 23:31:50 +0000
Message-ID: <230569.rc1358957016@nixpkgs.nixlore.dev>
In-Reply-To: <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev> <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#discussion_r1358957016
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -10,17 +11,18 @@
> [...]
>    src = fetchFromGitHub {
> +
>      owner = "umlaeute";
>      repo = "Gem";
> -    rev = "2edfde4f0587e72ef325e7f53681936dcc19655b";
> -    sha256 = "0k5sq128wxi2qhaidspkw310pdgysxs47agv09pkjgvch2n4d5dq";
> +    rev = "4ec12eef8716822c68f7c02a5a94668d2427037d";
> +    sha256 = "Y/Z7oJdKGd7+aSk8eAN9qu4ss+BOvzaXWpWGjfJqGJ8=";

```suggestion
    hash = "sha256-Y/Z7oJdKGd7+aSk8eAN9qu4ss+BOvzaXWpWGjfJqGJ8=";
```
