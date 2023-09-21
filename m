From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geoipupdate: MaxMind will stop support for plain http - switch to https
Date: Thu, 21 Sep 2023 16:18:24 +0000
Message-ID: <256530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256530
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz hi, is geoipupdate 5.1.1 using http to transfer the files rather than https? I got an email from Maxmind:

> Dear MaxMind customer,
> 
> We’re writing to follow up on our email from August. Between September 1 and 18, we saw GeoIP download requests from your account that are not being sent with HTTPS (see details below). To improve our server infrastructure and allow for better performance and efficiency, MaxMind will begin requiring HTTPS for GeoIP download requests in March 2024. To help customers get ready for this change, we will have a planned, temporary enforcement of this policy on October 17, 2023.

I don't know how to verify whether geoipupdate is using https.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256530
