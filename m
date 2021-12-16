From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade perforce packages: p4, p4v
Date: Thu, 16 Dec 2021 13:40:02 +0000
Message-ID: <110168.c995828056@nixpkgs.nixlore.dev>
In-Reply-To: <110168@nixpkgs.nixlore.dev>
References: <110168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110168#issuecomment-995828056
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download link does change, unfortunately.  Perforce only provides a link to the minor version, which always points to the latest patch release.

Also, I had a good look at using the shipped qt libs in case it allowed the crypto hack to be removed, but things got hacky very quickly and I wasn't able (so far) to fix a crash in qt web engine.  It was feeling like it would be a worse outcome.
