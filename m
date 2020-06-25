From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_15: init at 1.15beta1
Date: Thu, 25 Jun 2020 15:43:08 +0000
Message-ID: <91463.rc445655396@nixpkgs.nixlore.dev>
In-Reply-To: <91463.rc445613942@nixpkgs.nixlore.dev>
References: <91463@nixpkgs.nixlore.dev> <91463.rc445613942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91463#discussion_r445655396
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/ssl-cert-file-1.15.patch b/pkgs/development/compilers/go/ssl-cert-file-1.15.patch
> @@ -0,0 +1,85 @@
> [...]
> + 	untrustedRoots := make(map[string]bool)
> + 
> +@@ -233,7 +242,7 @@ func sslTrustSettingsResult(cert macOS.CFRef) (macOS.SecTrustSettingsResult, err
> + 	// the docs don't tell us what to do.
> + 	//
> + 	// "Trust settings for a given use apply if any of the dictionaries in the
> +-	// certificate’s trust settings array satisfies the specified use." suggests
> ++	// certificateÃÂÃÂ¢ÃÂÃÂÃÂÃÂs trust settings array satisfies the specified use." suggests

No idea - deleting.
