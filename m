From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuview: init at 2.12.1
Date: Sat, 19 Mar 2022 19:45:46 +0000
Message-ID: <162765.rc830520372@nixpkgs.nixlore.dev>
In-Reply-To: <162765.patch.52221374e5b4@nixpkgs.nixlore.dev>
References: <162765@nixpkgs.nixlore.dev> <162765.patch.52221374e5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162765#discussion_r830520372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/yuview/disable_version_check.patch b/pkgs/applications/video/yuview/disable_version_check.patch
> @@ -0,0 +1,15 @@
> +diff --git a/YUViewLib/src/common/Typedef.h b/YUViewLib/src/common/Typedef.h
> +--- a/YUViewLib/src/common/Typedef.h
> ++++ b/YUViewLib/src/common/Typedef.h
> +@@ -212,12 +212,7 @@ private:
> + #define YUVIEW_VERSION "Unknown"
> + #endif
> + 
> +-#ifndef YUVIEW_HASH

Could we force disable this by not defining `YUVIEW_HASH`?
