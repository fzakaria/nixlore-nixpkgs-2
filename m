From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: 0.15.1 -> 0.15.2
Date: Sun, 26 Sep 2021 15:11:47 +0000
Message-ID: <137830.r763706351@nixpkgs.nixlore.dev>
In-Reply-To: <137830@nixpkgs.nixlore.dev>
References: <137830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137830#pullrequestreview-763706351
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Release notes:

> This is a bug fix release without API or ABI changes, mainly to fix more known 0.15.0 and 0.15.1 regressions.

Changelog looks good:

> libass (0.15.2)
>  * Fix some known 0.15.x regressions:
>     * Fix Core Text font fallback failing on some fonts with multiple names
>     * Fix DirectWrite failing to look up any but the first loaded variant of system fonts
>  * Fix some format string bugs, which could lead to garbled log messages or on some platforms crashes
>  * Fix ass_set_fonts_dir failing to load long paths
>  * Better handling of control characters that have no associated font glyphs
>  * DirectWrite: font lookup is now closer to VSFilter
>  * DirectWrite: this font provider can now be built for UWP

Build result of `libass` (file listing) looks good.

Tested building the following packages on x86_64 NixOS: `ffmpeg` `gst_all_1.gst-plugins-bad`

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
