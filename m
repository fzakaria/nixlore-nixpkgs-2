From: "meain" <meain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect timezone reported in logseq
Date: Mon, 20 Feb 2023 15:52:34 +0000
Message-ID: <217320.c1437229402@nixpkgs.nixlore.dev>
In-Reply-To: <217320@nixpkgs.nixlore.dev>
References: <217320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217320#issuecomment-1437229402
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for more context, reverting back to the old commit works, as well as just applying the version bump without the appimage run changes also report the correct time. So, it is possible that you are probably correct about the following.

> I'm curious if there's an extra wrapper that appimage-run generates that isn't setting the timezone correctly, but that would be an appimage-run problem. Maybe somebody who's more intimate with the script might know.
