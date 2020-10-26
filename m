From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package is missing a runtime dependency on libseccomp
Date: Mon, 26 Oct 2020 05:29:14 +0000
Message-ID: <101734.c716312748@nixpkgs.nixlore.dev>
In-Reply-To: <101734@nixpkgs.nixlore.dev>
References: <101734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101734#issuecomment-716312748
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option 1 also requires patches to the code since it assumes the contents of the bindata `data.tar.gz` are in fact gzipped, and errors out if they're not.
