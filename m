From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: fix installed tests
Date: Sat, 28 Nov 2020 19:50:53 +0000
Message-ID: <105272.c735282726@nixpkgs.nixlore.dev>
In-Reply-To: <105272@nixpkgs.nixlore.dev>
References: <105272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105272#issuecomment-735282726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it was to limit what dependencies were available in the tests to avoid tests succeeding even though they would fail on live system.
