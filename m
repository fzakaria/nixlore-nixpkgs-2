From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 11:22:15 +0000
Message-ID: <202015.r1194012694@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#pullrequestreview-1194012694
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple small things and a couple questions.

Generally, I think platform-specific deps should be guarded behind positive platform flags. It only ever makes sense to use these on the specific platforms they support/are made for.  
Things that should work on multiple platforms but we don't support it on a specific one yet is okay behind negative flags; ideally with a comment.
