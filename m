From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: 0.10.3 -> 0.10.4
Date: Sun, 15 Aug 2021 10:37:23 +0000
Message-ID: <134082.r730173285@nixpkgs.nixlore.dev>
In-Reply-To: <134082@nixpkgs.nixlore.dev>
References: <134082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134082#pullrequestreview-730173285
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good to me. https://github.com/pimutils/khal/compare/v0.10.3...v0.10.4

> * DROPPED support for Python 3.5
> * CHANGE ikhal: tab (and shift tab) jump from the events back to the calendar
> * NEW Add symbol for events with at least one alarm
> * FIX URL can now be set/updated from ikhal
> * FIX Imported events without an end or duration will now last one day if  `DTSTART` is a date (as per RFC) or one hour if it is a datetime.

Builds and works on my machine.

![屏幕截图 2021-08-15 18 36 40](https://user-images.githubusercontent.com/20080233/129475643-2dd1d1e8-8236-422a-85e4-8e298a96e154.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
