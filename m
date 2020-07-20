From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: 4.0.12 -> 4.2.8
Date: Mon, 20 Jul 2020 20:52:13 +0000
Message-ID: <92719.c661326841@nixpkgs.nixlore.dev>
In-Reply-To: <92719@nixpkgs.nixlore.dev>
References: <92719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92719#issuecomment-661326841
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually just caught an issue with tests- current test is using cross-version clients, and 3.4 to 4.2 doesn't work. quick update inbound.
