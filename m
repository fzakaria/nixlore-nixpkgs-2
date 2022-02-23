From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.5.0 -> 2.6.0
Date: Wed, 23 Feb 2022 19:00:43 +0000
Message-ID: <161467.r891549365@nixpkgs.nixlore.dev>
In-Reply-To: <161467@nixpkgs.nixlore.dev>
References: <161467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161467#pullrequestreview-891549365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

- Removed x264 dependency, which we do not use.
- ffmpeg 5 should now be supported, but we might not want to switch to it yet? (`ffmpeg` attribute currently defaults to 4).
- Various fixes.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
