From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub unusable on stable(2.3.2) and unstable(3.4.2) versions
Date: Tue, 06 Jun 2023 18:22:18 +0000
Message-ID: <234801.c1579250209@nixpkgs.nixlore.dev>
In-Reply-To: <234801@nixpkgs.nixlore.dev>
References: <234801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234801#issuecomment-1579250209
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to see anything indicating the error in the log, other than a mention of not finding `libsecret`, which is weird because that is included in the FHS env.

Can you try once again on latest unstable (3.4.2), just launching the app from command line and pushing the sign in button, and seeing if there's anything in console logs as well?
