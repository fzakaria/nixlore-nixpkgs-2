From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Thu, 13 Jul 2023 12:57:38 +0000
Message-ID: <242970.c1634199287@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1634199287
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually even with the timezone set I am getting error synchronizing some calendars resulting in them not appearing at all.

```
Calendar: NS_ERROR_XPC_JS_THREW_JS_OBJECT: ParserError: invalid line (no token ";" or ":") "America/Toronto[2023c]"'ParserError: invalid line (no token ";" or ":") "America/Toronto[2023c]"' when calling method: [calITimezoneService::getTimezone]
    getTimezone resource:///modules/calendar/calStorageHelpers.jsm:83
    newDateTime resource:///modules/calendar/calStorageHelpers.jsm:111
    getEventFromRow resource:///modules/calendar/CalStorageItemModel.jsm:690
    getEventFromRow resource:///modules/calendar/CalStorageCachedItemModel.jsm:159
    start resource:///modules/calendar/CalStorageItemModel.jsm:195
    handleResultInner resource:///modules/calendar/CalStorageDatabase.jsm:236
CalStorageDatabase.jsm:250
```
