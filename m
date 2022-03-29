From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 29 Mar 2022 22:21:57 +0000
Message-ID: <148618.c1082426832@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1082426832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, some projects have a hard dependency on gobject-introspection

Is there anything (other than perhaps UI development tools) that absolutely requires the introspection data and won't work at all without it?

My understanding was that pretty much everything will run without the introspection data, but will simply not allow introspection if the introspection data is missing.

#166199 will make sure the introspection libraries (but not the generated data) are available, so builds shouldn't fail due to gobject-introspection being missing.
