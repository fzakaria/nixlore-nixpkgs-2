From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steghide: init at 0.5.1
Date: Mon, 03 Oct 2022 13:01:47 +0000
Message-ID: <191212.rc985756017@nixpkgs.nixlore.dev>
In-Reply-To: <191212.patch.20584b6e9d32@nixpkgs.nixlore.dev>
References: <191212@nixpkgs.nixlore.dev> <191212.patch.20584b6e9d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191212#discussion_r985756017
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/steghide/steghide-gcc6.patch b/pkgs/tools/graphics/steghide/steghide-gcc6.patch
> @@ -0,0 +1,22 @@
> [...]
> + 	 **/
> + 	void done (float rate, float avgweight = NoAvgWeight) const ;
> + 
> +-	static const float NoAvgWeight = -1.0 ;
> ++	static constexpr float NoAvgWeight = -1.0 ;
> + 
> + 	protected:
> + 	std::string vcompose (const char *msgfmt, va_list ap) const ;

The same patch from Fedora seems a bit more thorough: https://src.fedoraproject.org/rpms/steghide/blob/rawhide/f/steghide-0.5.1-gcc70.patch
