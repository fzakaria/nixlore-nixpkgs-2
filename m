From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: init at 97.0-2
Date: Tue, 21 Dec 2021 02:34:22 +0000
Message-ID: <151439.c998420129@nixpkgs.nixlore.dev>
In-Reply-To: <151439@nixpkgs.nixlore.dev>
References: <151439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151439#issuecomment-998420129
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand the problem - I'm reading a downloaded file during eval time. I'm going to change the firefox wrapper to accept filenames as well as verbatim text/attrSets for extraPrefs/extraPolicies. That will probably trigger a rebuild of existing firefox wrappers, but those are the fast part of the build.
