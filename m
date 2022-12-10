From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsm-client: 8.1.15.1 -> 8.1.17.0
Date: Sat, 10 Dec 2022 18:34:39 +0000
Message-ID: <205374.c1345357295@nixpkgs.nixlore.dev>
In-Reply-To: <205374@nixpkgs.nixlore.dev>
References: <205374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205374#issuecomment-1345357295
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When IBM updated their tsm-client distribution yesterday, they missed to publish the archive at the usual place.  Due to other changes, I assumed that IBM is permanently moving their archives and adapted the build recipe accordingly.  However, the archive also appeared at the usual place, so I reverted those changes and replaced them with a simple version update.

The pull request text is updated.
