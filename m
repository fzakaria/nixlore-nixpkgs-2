From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Tue, 16 Nov 2021 20:39:44 +0000
Message-ID: <146157.r807806737@nixpkgs.nixlore.dev>
In-Reply-To: <146157@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#pullrequestreview-807806737
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I thought that's what buildInputs was for? how do I know in the future when to use buildInputs and when to wrap with wrapProgram?

You can actually not specify runtime dependencies via nixpkgs (at least not without makeWrapper). What you are specifying are libraries to be linked, and it only differs from nativeBuildInputs (which is often conceived as build dependencies) in a cross compiling sense.

Reviewed-by: legendofmiracles <legendofmiracles@users.noreply.github.com>
