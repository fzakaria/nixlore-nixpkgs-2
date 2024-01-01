From: "e-tho" <e-tho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix(xfce.thunar): Make base package overridable
Date: Mon, 01 Jan 2024 18:05:29 +0000
Message-ID: <248095.c1873422466@nixpkgs.nixlore.dev>
In-Reply-To: <248095@nixpkgs.nixlore.dev>
References: <248095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248095#issuecomment-1873422466
X-GitHub-Login: e-tho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue when trying to add "--disable-wallpaper-plugin" to `configureFlags` via `overrideAttrs` in addition to plugins in `thunarPlugins` via an `override`. A fix will be much appreciated 
@bobby285271 @romildo @muscaln
