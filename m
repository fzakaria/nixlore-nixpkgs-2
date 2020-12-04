From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 17:03:58 +0000
Message-ID: <95226.c738897779@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738897779
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I added a way to override the version. Try the latest commit of the same branch. Now instead of using `fetchgit`, try using `fetchFromGitLab`, without any `postFetch` hooks or whatever. Just make sure to pass the `disableGitLfsCheck = true;` and `overrideVersion = <revision of commit used to fetch source>` while `import`ing.
