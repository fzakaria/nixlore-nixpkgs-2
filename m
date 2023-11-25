From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Sat, 25 Nov 2023 06:11:21 +0000
Message-ID: <244591.c1826227695@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#issuecomment-1826227695
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Separated addon sideloading into its own option, which is enabled for only LibreWolf by default, and is now what is checked by the wrapper builder. I also made a small fix to the extension ID check error message.
> 
> Would it be possible to have versions of Firefox compiled to allow addon sideloading that are cached, so people don't need to compile Firefox themself?

Yes please, since this merge I haven't been able to correctly use wrapFirefox even with librewolfUnwrapped as it will keep asking for a browser with signature enforcement disabled and sideloading enabled. Alternatively, would be nice to have precompiled versions of firefox with sideloading enabled that would work with wrapFirefox nicely.
