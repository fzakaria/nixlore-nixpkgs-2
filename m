From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-export-templates: missing templates for targets other than Linux
Date: Mon, 10 Mar 2025 00:03:28 +0000
Message-ID: <170469.c2709146026@nixpkgs.nixlore.dev>
In-Reply-To: <170469@nixpkgs.nixlore.dev>
References: <170469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170469#issuecomment-2709146026
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Godot 4 has the full set of templates from the upstream binary blob release.  However, we have the opposite problem in that we don't have a source-built export template at all.

I'm planning on adding a source-built template package and then we'll likely continue to package the binary one as well.
