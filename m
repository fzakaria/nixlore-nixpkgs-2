From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Fri, 08 Jan 2021 04:29:26 +0000
Message-ID: <108738.c756539280@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#issuecomment-756539280
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt It looks like `native-dialog` requires either zenity or kdialog to be in `PATH`: https://github.com/balthild/native-dialog-rs/blob/master/src/dialog_impl/gnu/mod.rs.
