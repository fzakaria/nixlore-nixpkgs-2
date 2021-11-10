From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] GNOME Updates
Date: Wed, 10 Nov 2021 09:47:43 +0000
Message-ID: <145269.c964955169@nixpkgs.nixlore.dev>
In-Reply-To: <145269@nixpkgs.nixlore.dev>
References: <145269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145269#issuecomment-964955169
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks about right, unfortunately `sysprof` and `tracker` are dependency of `gtk3` so they cause a mass rebuild.
