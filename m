From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin "Show Hidden Places" Option is greyed out
Date: Mon, 25 Jul 2022 09:52:01 +0000
Message-ID: <182350.c1193830723@nixpkgs.nixlore.dev>
In-Reply-To: <182350@nixpkgs.nixlore.dev>
References: <182350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182350#issuecomment-1193830723
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I rename the file and restart dolphin, it does not fix the issue unfortunately

Anyway, here the content of the file (without private information)
```
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE xbel>
<xbel xmlns:kdepriv="http://www.kde.org/kdepriv" xmlns:mime="http://www.freedesktop.org/standards/shared-mime-info"
    xmlns:bookmark="http://www.freedesktop.org/standards/desktop-bookmarks">
    <bookmark href="remote:/">
        <title>Network</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="folder-network" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/4</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>
    <bookmark href="trash:/">
        <title>Trash</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="user-trash-full" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/5</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>

    ... many private bookmarks ...

    <info>
        <metadata owner="http://www.kde.org">
            <GroupState-Places-IsHidden>false</GroupState-Places-IsHidden>
            <GroupState-Remote-IsHidden>false</GroupState-Remote-IsHidden>
            <GroupState-Devices-IsHidden>false</GroupState-Devices-IsHidden>
            <GroupState-RemovableDevices-IsHidden>false</GroupState-RemovableDevices-IsHidden>
            <GroupState-Tags-IsHidden>false</GroupState-Tags-IsHidden>
            <withBaloo>true</withBaloo>
            <GroupState-SearchFor-IsHidden>false</GroupState-SearchFor-IsHidden>
            <GroupState-RecentlySaved-IsHidden>false</GroupState-RecentlySaved-IsHidden>
            <kde_places_version>4</kde_places_version>
        </metadata>
    </info>

    <bookmark href="timeline:/today">
        <title>Modified Today</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="go-jump-today" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/6</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>
    <bookmark href="timeline:/yesterday">
        <title>Modified Yesterday</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="view-calendar-day" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/7</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>
    <bookmark href="search:/documents">
        <title>Documents</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="folder-text" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/8</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>
    <bookmark href="search:/images">
        <title>Images</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="folder-images" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/9</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>
    <bookmark href="search:/audio">
        <title>Audio</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="folder-sound" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/10</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>
    <bookmark href="search:/videos">
        <title>Videos</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="folder-videos" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <ID>1618909623/11</ID>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
        </info>
    </bookmark>
    <separator>
        <info>
            <metadata owner="http://www.kde.org">
                <UDI>/org/freedesktop/UDisks2/block_devices/nvme0n1p6</UDI>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="drive-harddisk" />
            </metadata>
        </info>
        <title>LGEFI</title>
    </separator>
    <separator href="file:///">
        <info>
            <metadata owner="http://www.kde.org">
                <UDI>/org/freedesktop/UDisks2/block_devices/nvme0n1p2</UDI>
                <isSystemItem>true</isSystemItem>
                <IsHidden>false</IsHidden>
            </metadata>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="drive-harddisk-root" />
            </metadata>
        </info>
        <title>nixos</title>
    </separator>
    <bookmark href="">
        <title>Project Folder</title>
        <info>
            <metadata owner="http://freedesktop.org">
                <bookmark:icon name="folder-favorites" />
            </metadata>
            <metadata owner="http://www.kde.org">
                <OnlyInApp>kdenlive</OnlyInApp>
                <ID>1644311146/0</ID>
            </metadata>
        </info>
    </bookmark>
</xbel>
```
