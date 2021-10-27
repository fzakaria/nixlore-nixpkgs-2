From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Pantheon updates 2021-10-25, 2021-10-26
Date: Wed, 27 Oct 2021 00:08:43 +0000
Message-ID: <142810.c952425309@nixpkgs.nixlore.dev>
In-Reply-To: <142810@nixpkgs.nixlore.dev>
References: <142810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142810#issuecomment-952425309
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Not sure what is happening with ofborg?~~

But since this is not merged, I am going to push the 2021-10-26 updates here. As granite has already caused a rebuild for almost every Pantheon packages, I hope it will be fine to do so...

### epiphany

- https://github.com/elementary/browser/pull/41

We have new `tab-view: Update close button position on startup` patch to add. The patch is also in upstream, see https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/1025

### calculator

https://github.com/elementary/calculator/releases/tag/1.7.1
https://github.com/elementary/calculator/compare/1.7.0...1.7.1

> Minor updates:
>
> - Showing advanced controls only affects the focused window
> - Focus the main text entry on startup
> - Show the correct window title in Multitasking View
> - Updated translations
> - Added 'New Window' Desktop Action

### appcenter

https://github.com/elementary/appcenter/releases/tag/3.8.1
https://github.com/elementary/appcenter/compare/3.8.0...3.8.1

> Fixes:
> 
> - Don't store $0 app installs as paid
> - Fix missing illicit substances icon
> - Don't show plugins on the homepage
> - Only show "Multiplayer" badge for games
> 
> Improvements:
> 
> - Show installation progress in a more compact way
> - Updated translations

Both downstream patches are still needed.

### calendar

https://github.com/elementary/calendar/releases/tag/6.0.3
https://github.com/elementary/calendar/compare/6.0.2...6.0.3

> Fixes:
> 
> - Ensure Calendar runs in the background on startup
> - Fix memory leak when getting timezone information
> - Reliably read Windows-style timezones
> 
> Minor Updates:
> 
> - Updated translations

For the first fix, they updated the exec line in desktop files.

### wingpanel-indicator-notifications

https://github.com/elementary/wingpanel-indicator-notifications/releases/tag/6.0.2
https://github.com/elementary/wingpanel-indicator-notifications/compare/6.0.1...6.0.2

> Minor updates:
> 
> - Fix DBus listening on Fedora
> - Updated translations

oooooh I found this

- https://github.com/elementary/wingpanel-indicator-notifications/pull/225

### photos

https://github.com/elementary/photos/releases/tag/2.7.3
https://github.com/elementary/photos/compare/2.7.2...2.7.3

> Fixes:
> 
> - Focus photos on startup when previewing to fix navigating with left and right arrow keys
> - Fix a possible crash with invalid date and time info
> 
> Minor updates:
> 
> - Move Toggle Sidebar and Toggle Photo Info actions to the main menubutton
> - Translation updates

### applications-menu

https://github.com/elementary/applications-menu/releases/tag/2.9.1
https://github.com/elementary/applications-menu/compare/2.9.0...2.9.1

> Improvements:
> 
> - Show secondary click menu for search results
> - Updated translations

### camera

https://github.com/elementary/camera/releases/tag/6.0.1
https://github.com/elementary/camera/compare/6.0.0...6.0.1

> Improvements:
> - Take full-resolution pictures
> 
> Fixes:
> - Fix restoring window size
> 
> Minor updates:
> 
> - Updated translations

Still works for me, but unfortunately for davidak https://github.com/elementary/camera/issues/182 probably does not get a fix.
