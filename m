From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 2.0.0 -> 2.0.5
Date: Mon, 22 May 2023 07:14:28 +0000
Message-ID: <233184.c1556667552@nixpkgs.nixlore.dev>
In-Reply-To: <233184@nixpkgs.nixlore.dev>
References: <233184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233184#issuecomment-1556667552
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
conan-aarch64-darwin> FAILED conans/test/functional/command/profile_test.py::DetectCompilersTest::test_detect_default_compilers - AssertionError: 'clang' != 'apple-clang'
conan-aarch64-darwin> FAILED conans/test/functional/tools/test_apple_tools.py::test_xcrun - Exception: 
conan-aarch64-darwin> FAILED conans/test/functional/tools/test_apple_tools.py::test_xcrun_in_tool_requires - Exception: 
conan-aarch64-darwin> FAILED conans/test/functional/tools/test_apple_tools.py::test_xcrun_in_required_by_tool_requires - Exception: 
conan-aarch64-darwin> FAILED conans/test/functional/tools/test_files.py::TestConanToolFiles::test_download - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_upload_sources_backup - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_download_origin_first - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_download_origin_last - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_sources_backup_server_error_500 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_upload_sources_backup_creds_needed - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_download_sources_multiurl - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_ok_when_origin_breaks_midway_list - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_ok_when_origin_authorization_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_ok_when_origin_bad_sha256 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/backup_sources_test.py::TestDownloadCacheBackupSources::test_export_then_upload_workflow - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/test_source_download_password.py::test_source_download_password - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/tgz_macos_dot_files_test.py::TgzMacosDotFilesTest::test_dot_files - FileNotFoundError: [Errno 2] No such file or directory: 'xattr'
conan-aarch64-darwin> FAILED conans/test/functional/command/config_install_test.py::ConfigInstallTest::test_config_install_requester - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/cache/download_cache_test.py::TestDownloadCache::test_user_downloads_cached_newtools - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/conanfile/conan_data_test.py::ConanDataTest::test_conan_data_as_source_newtools - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> FAILED conans/test/integration/lockfile/test_lock_requires_revisions.py::test_conditional_os[requires] - AssertionError: assert 'nix' not in 'Using lockf...ccessfully\n'
conan-aarch64-darwin> FAILED conans/test/integration/lockfile/test_lock_requires_revisions.py::test_conditional_os[tool_requires] - AssertionError: assert 'nix' not in 'Using lockf...ccessfully\n'
conan-aarch64-darwin> FAILED conans/test/unittests/util/apple_test.py::AppleTest::test_xcrun - conans.errors.ConanException: Command 'xcrun --find clang' failed with erro...
conan-aarch64-darwin> ERROR conans/test/functional/command/profile_test.py::DetectCompilersTest::test_detect_default_in_mac_os_using_gcc_as_default - Failed: Required 'gcc' tool version 'Any' is not available
conan-aarch64-darwin> ERROR conans/test/integration/remote/rest_api_test.py::RestApiTest::test_get_conan - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/integration/remote/rest_api_test.py::RestApiTest::test_get_package - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/integration/remote/rest_api_test.py::RestApiTest::test_remove - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/integration/remote/rest_api_test.py::RestApiTest::test_remove_packages - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/integration/remote/rest_api_test.py::RestApiTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/integration/remote/rest_api_test.py::RestApiTest::test_server_capabilities - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/integration/remote/rest_api_test.py::RestApiTest::test_upload_huge_conan - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestDownload::test_download - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestDownload::test_download_iterate_url - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestDownload::test_download_forbidden - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestDownload::test_download_authorized - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestDownload::test_download_retries_500_errors - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestDownload::test_download_no_retries_errors - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestGet::test_get_tgz - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestGet::test_get_tgz_strip_root - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestGet::test_get_gunzip - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestGet::test_get_gunzip_destination - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestGet::test_get_gunzip_destination_subfolder - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
conan-aarch64-darwin> ERROR conans/test/unittests/tools/files/test_downloads.py::TestGet::test_get_filename_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
```
