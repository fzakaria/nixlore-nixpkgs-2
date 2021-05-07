From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rippled: unbreak build
Date: Fri, 07 May 2021 15:29:05 +0000
Message-ID: <121950.c834524581@nixpkgs.nixlore.dev>
In-Reply-To: <121950@nixpkgs.nixlore.dev>
References: <121950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121950#issuecomment-834524581
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the leaveDotGit param results in a different has any time the remote repo changes (long standing #8567), I don't currently have a good solution for it. 

I guess we could do some odd substitution magic to parse out the revision information separately and push it into the make inputs, but seems like a nightmare to maintain in this large of a build
