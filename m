From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 13:27:36 +0000
Message-ID: <244477.c1645584097@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645584097
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I understand now. LoadCredential will fix the permissions securely. 

Sort of, but it will not "fix"/change the permissions of the original file.

> On that note - yes, I would prefer if all were adding here is support for the variables suffixed by _FILE. If you can drop conditional logic around that and drop support for non-_FILE creds then I think we're good to go slightly_smiling_face

I just pushed an update to do that.
