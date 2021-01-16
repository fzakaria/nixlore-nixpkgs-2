From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:40:29 +0000
Message-ID: <108562.rc558777784@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558616633@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558616633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558777784
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/hooks/octave-write-required-octave-packages-hook.sh b/pkgs/development/interpreters/octave/hooks/octave-write-required-octave-packages-hook.sh
> @@ -0,0 +1,17 @@
> +# Setup hook for writing octave packages that are run-time dependencies for

Other than shortening the words themselves, the only other alternative is to remove the first `octave` and the `hook` at the end. I think the `hook` should stay, but the leading `octave` can be removed. Is that shorter enough, or should I attempt a complete re-name?
