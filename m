From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca: 41.0 -> 41.1
Date: Wed, 08 Dec 2021 16:15:22 +0000
Message-ID: <149656.r826642103@nixpkgs.nixlore.dev>
In-Reply-To: <149656@nixpkgs.nixlore.dev>
References: <149656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149656#pullrequestreview-826642103
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/orca/41/orca-41.1.news) look okay:

> 41.1 - 1 December 2021
> 
> Web:
> 
> * Fix presentation of selected items in datalist
> 
> * Fix issue causing non-rendered headings being combined with
>   other, rendered elements when presenting line contents
> 
> * Improve behavior when focused back/forward button is pressed
> 
> * Improve presentation of subscript and superscript elements
>   (requires implementations exposing the associated AT-SPI2
>   roles)
> 
> * Attempt to identify and present custom-element images
> 
> * Fix SayAll for rich-text editors
> 
> * Treat all list items inside listboxes as focus mode widgets
>   regardless of authoring
> 
> * Clear cached objects when not dumping full cache for child change
>   to prevent skipping over newly-added content
> 
> * Fix speech generator for browser alerts
> 
> * Fix issues causing certain spin buttons to not be presented correctly
> 
> General:
> 
> * Modify collections module import for Python3.10 compatibility
> 
> * Event Manager: Handle name/description change floods
> 
> * Adjust string for repeats when presenting text changes
> 
> * Clear flat review context when page tab lists emit selection-changed
>   to eliminate stale context (e.g. in a wizard)
> 
> * Improve presentation of indeterminate progress bars (busy indicators)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
