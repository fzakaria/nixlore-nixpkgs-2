From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: make it socket-activated
Date: Fri, 06 Jan 2023 10:38:37 +0000
Message-ID: <207914.c1373454699@nixpkgs.nixlore.dev>
In-Reply-To: <207914@nixpkgs.nixlore.dev>
References: <207914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207914#issuecomment-1373454699
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the the libvirtd NixOS tests fails with your changes and `socketActivation` enabled due to the autostart issue. I appreciate the style fixes but they make reviewing this PR unnecessarily painful. Two commits would've been nice.
