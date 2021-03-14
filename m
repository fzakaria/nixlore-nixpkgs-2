From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: fix when x11 is disabled
Date: Sun, 14 Mar 2021 17:57:13 +0000
Message-ID: <116299.c798950011@nixpkgs.nixlore.dev>
In-Reply-To: <116299@nixpkgs.nixlore.dev>
References: <116299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116299#issuecomment-798950011
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot guarantee that it is not pulled by something else in the new version (still packaging new dependencies) but the xft docs are gated on xft being enabled.
