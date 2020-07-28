From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add the ability to optionally use NSS 3.44
Date: Tue, 28 Jul 2020 20:45:43 +0000
Message-ID: <94101.c665273716@nixpkgs.nixlore.dev>
In-Reply-To: <94101@nixpkgs.nixlore.dev>
References: <94101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94101#issuecomment-665273716
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I should have worded that differently. What I meant was that the current nss would continue to be used unless it's set to a different version.

In other words, this doesn't change the nss version for all Qt programs but rather makes it possible to change it for programs which fail with the current version.
