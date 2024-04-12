From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life mongodb versions
Date: Fri, 12 Apr 2024 13:41:45 +0000
Message-ID: <195448.c2051787498@nixpkgs.nixlore.dev>
In-Reply-To: <195448@nixpkgs.nixlore.dev>
References: <195448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195448#issuecomment-2051787498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MongoDB 4.4 has been dropped on master. Existing UniFi 7 and 8 users on the unstable branches, who do not have expressions inlined, will have MongoDB upgraded to 5.0 in the next bumps. Please consult the [official upgrade instructions](https://www.mongodb.com/docs/manual/release-notes/5.0-upgrade-standalone/) if necessary.

MongoDB 5.0 will go EOL in NixOS 24.05 release, so the same instructions in https://github.com/NixOS/nixpkgs/issues/195448#issuecomment-1785337014 still apply.
