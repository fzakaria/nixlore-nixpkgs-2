From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package DROID
Date: Sat, 20 Feb 2021 18:11:00 +0000
Message-ID: <113806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113806
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
(copied from their README)
DROID is a software tool developed by The National Archives to perform automated batch identification of file formats. Developed by its Digital Preservation Department as part of its broader digital preservation activities, DROID is designed to meet the fundamental requirement of any digital repository to be able to identify the precise format of all stored digital objects, and to link that identification to a central registry of technical information about that format and its dependencies.

**Metadata**

* homepage URL: https://digital-preservation.github.io/droid/
* source URL: https://github.com/digital-preservation/droid
* license: bsd3
* platforms: unix, linux, darwin
I couldn't get mvn2nix to work, the test fails to run, I get this in the log files :
```-------------------------------------------------------------------------------
Test set: uk.gov.nationalarchives.droid.profile.ProfileDiskActionTest
-------------------------------------------------------------------------------
Tests run: 2, Failures: 1, Errors: 1, Skipped: 0, Time elapsed: 0.001 s <<< FAILURE! - in uk.gov.nationalarchives.droid.profile.ProfileDiskActionTest
uk.gov.nationalarchives.droid.profile.ProfileDiskActionTest.testSaveProfileToFile  Time elapsed: 0 s  <<< ERROR!
java.lang.NoClassDefFoundError: uk/gov/nationalarchives/droid/results/handlers/ProgressObserver
    at uk.gov.nationalarchives.droid.profile.ProfileDiskActionTest.testSaveProfileToFile(ProfileDiskActionTest.java:127)
Caused by: java.lang.ClassNotFoundException: uk.gov.nationalarchives.droid.results.handlers.ProgressObserver
    at uk.gov.nationalarchives.droid.profile.ProfileDiskActionTest.testSaveProfileToFile(ProfileDiskActionTest.java:127)

uk.gov.nationalarchives.droid.profile.ProfileDiskActionTest.testLoadProfileFromFile  Time elapsed: 0 s  <<< FAILURE!
java.lang.AssertionError
    at uk.gov.nationalarchives.droid.profile.ProfileDiskActionTest.testLoadProfileFromFile(ProfileDiskActionTest.java:168)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113806
