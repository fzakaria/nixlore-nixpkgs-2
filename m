From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: fix build on darwin
Date: Tue, 30 Aug 2022 13:12:27 +0000
Message-ID: <188912.c1231649592@nixpkgs.nixlore.dev>
In-Reply-To: <188912@nixpkgs.nixlore.dev>
References: <188912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188912#issuecomment-1231649592
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knl `authorizationStatusForMediaType` is on macOS 10.14+. Maybe we just need to bump the SDK version?
