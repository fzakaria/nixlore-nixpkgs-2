From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Sat, 04 Apr 2026 09:30:35 +0000
Message-ID: <195512.c4186837430@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-4186837430
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#506089 adds logic that downloads Krisp, and Python script that patches it (and another one that deploy's it), this time around the approach is more resilient instead of simple searching for mangled C++ strings (See the PR for more info)
