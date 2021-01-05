From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: Provide a way to enable raw thumbnails
Date: Tue, 05 Jan 2021 01:52:03 +0000
Message-ID: <108444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108444
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Context**
When you're doing photography you might shoot in raw format. A file which contains the raw data of the image sensor captured that image.
The current problem is: When you insert an sd card with raw images you don't see any previews in `nautilus` (didn't checked kde file manager).

**Solution**
I'd like to have a NixOS option to enable raw thumbnail support. Normally `ufraw` is used to accomplish that task.

Since the package is broken I started adding `nufraw` since it seems to be the `sucessor` (see https://github.com/asbachb/nixpkgs/tree/new/nufraw)

I guess the part currently missing is to create a thumbnailer entry which could be used for nautilus to create these thumbnail previews which I'm currently unsure how to implement.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108444
