From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Sat, 02 Oct 2021 00:53:45 +0000
Message-ID: <137870.c932650398@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-932650398
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building bash and pcre on that PR and it all went fine. I didn't see the failure before with stage3.
I'm going to test quickly without adding libiconv to stage2
