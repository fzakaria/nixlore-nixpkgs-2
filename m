From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: error loading libfuse.so.2
Date: Fri, 10 Mar 2023 23:03:39 +0000
Message-ID: <155278.c1464615618@nixpkgs.nixlore.dev>
In-Reply-To: <155278@nixpkgs.nixlore.dev>
References: <155278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155278#issuecomment-1464615618
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then i get a different error.
> 
> ```
> Could not connect to X session manager: None of the authentication protocols specified are supported
> Could not connect to X session manager: None of the authentication protocols specified are supported
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to DownloadingDepots with ""
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to DownloadingDepots with ""
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to ProcessingInstallScript with ""
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to SynchronizingCloud with ""
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to SynchronizingControllerConfig with ""
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to CreatingProcess with ""
> GameAction [AppID 1572920, ActionID 2] : LaunchApp waiting for user response to CreatingProcess ""
> 
> GameAction [AppID 1572920, ActionID 2] : LaunchApp continues with user response "CreatingProcess"
> Could not connect to X session manager: None of the authentication protocols specified are supported
> Could not connect to X session manager: None of the authentication protocols specified are supported
> GameAction [AppID 1572920, ActionID 2] : LaunchApp failed with AppError_28 with "/home/davidak/.local/share/Steam/steamapps/common/SuperTux/SuperTux.AppImage"
> GameAction [AppID 1572920, ActionID 2] : LaunchApp changed task to Failed with ""
> ```
> 
> I see if upstream can fix it.

Did you attempt running it with the Steam launch parameters set to `appimage-run %command%`, while appimage-run was installed?
